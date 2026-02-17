// ============================================================
// Universal Form Submission Handler for All 12 Loan Types
// Node.js + Express Backend
// ============================================================

require('dotenv').config();
const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const validator = require('validator');

const app = express();
app.use(express.json());

// ============================================================
// MIDDLEWARE CONFIGURATION
// ============================================================

// Enhanced CORS configuration
app.use(cors({
    origin: '*', // In production, specify your frontend URL
    methods: ['GET', 'POST', 'PATCH', 'DELETE'],
    allowedHeaders: ['Content-Type', 'Authorization']
}));

app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

// Serve static files from the current directory
app.use(express.static('.'));

// Request logging middleware
app.use((req, res, next) => {
    console.log(`[${new Date().toISOString()}] ${req.method} ${req.path}`);
    next();
});

// ============================================================
// DATABASE CONNECTION POOL
// ============================================================

let pool;

async function initializeDatabase() {
    try {
        pool = mysql.createPool({
            host: process.env.DB_HOST || 'localhost',
            user: process.env.DB_USER || 'sri_loans_app',
            password: process.env.DB_PASS || '',
            database: process.env.DB_NAME || 'sri_solutions',
            waitForConnections: true,
            connectionLimit: 10,
            queueLimit: 0,
            enableKeepAlive: true,
            keepAliveInitialDelay: 0
        });

        // Test the connection
        const connection = await pool.getConnection();
        console.log('✓ Database connected successfully');
        connection.release();
        return true;
    } catch (error) {
        console.error('✗ Database connection failed:', error.message);
        return false;
    }
}

// ============================================================
// LOAN TYPE CONFIGURATION
// ============================================================

const LOAN_TYPE_CONFIG = {
    personal_loan: {
        prefix: 'PL',
        requiredFields: ['fullName', 'email', 'contactNumber', 'netSalary', 'workExperience'],
        optionalFields: ['alternateNumber', 'existingEMI', 'loanPurpose', 'presentCompanyName']
    },
    business_loan: {
        prefix: 'BL',
        requiredFields: ['fullName', 'email', 'contactNumber', 'designation', 'companyName'],
        optionalFields: ['alternateNumber', 'preferredTime', 'additionalComments', 'loanPurpose']
    },
    home_loan: {
        prefix: 'HL',
        requiredFields: ['fullName', 'email', 'contactNumber', 'companyName', 'loanAmount'],
        optionalFields: ['alternateNumber', 'loanPurpose', 'additionalDetails']
    },
    auto_loan: {
        prefix: 'AL',
        requiredFields: ['fullName', 'email', 'contactNumber', 'autoLoanType'],
        optionalFields: ['alternateNumber', 'vehicleType', 'vehicleModel']
    },
    working_capital: {
        prefix: 'WC',
        requiredFields: ['fullName', 'email', 'contactNumber', 'companyName'],
        optionalFields: ['alternateNumber', 'workingCapitalPurpose', 'monthlyExpenses', 'monthlyRevenue']
    },
    od_cc: {
        prefix: 'OD',
        requiredFields: ['fullName', 'email', 'contactNumber', 'companyName'],
        optionalFields: ['alternateNumber', 'securedODLimit', 'unsecuredODLimit', 'securedCollateralType', 'securedCollateralDetails']
    },
    lap_loan: {
        prefix: 'LP',
        requiredFields: ['fullName', 'email', 'contactNumber', 'propertyType'],
        optionalFields: ['alternateNumber', 'propertyDetails']
    },
    education_loan: {
        prefix: 'EL',
        requiredFields: ['fullName', 'email', 'contactNumber', 'studyDestination', 'courseName', 'fatherName'],
        optionalFields: ['alternateNumber', 'institution', 'fatherOccupation', 'loanMode'],
        conditionalFields: {
            pl_mode: ['netSalary', 'workExperience', 'plCompanyName'],
            bl_mode: ['companyName', 'companyType']
        }
    },
    commercial_vehicle: {
        prefix: 'CV',
        requiredFields: ['fullName', 'email', 'contactNumber', 'vehicleLoanType'],
        optionalFields: ['alternateNumber', 'vehicleCategory', 'vehicleCapacity']
    },
    commercial_equipment: {
        prefix: 'CE',
        requiredFields: ['fullName', 'email', 'contactNumber', 'equipmentLoanType', 'equipmentType'],
        optionalFields: ['alternateNumber', 'equipmentSupplier', 'equipmentSpecs']
    },
    balance_transfer: {
        prefix: 'BT',
        requiredFields: [
            // Company Information (Required)
            'companyName',
            'companyType',
            'incorporationYear',
            'annualTurnover',
            'location',
            'loanAmount',
            // Balance Transfer Details (Required)
            'existingBank',
            'outstandingAmount',
            // Personal Details (Required)
            'fullName',
            'email',
            'contactNumber',
            'alternateNumber'
        ],
        optionalFields: [
            // Balance Transfer Details (Optional)
            'existingLoanType',
            'currentRate',
            'topupAmount',
            'topupPurpose'
        ]
    },
    cgtsme_loan: {
        prefix: 'CG',
        requiredFields: ['fullName', 'email', 'contactNumber', 'cgtsmeLoanType'],
        optionalFields: ['alternateNumber', 'businessActivity']
    }
};

// ============================================================
// VALIDATION FUNCTIONS
// ============================================================

function validateEmail(email) {
    return validator.isEmail(email);
}

function validatePhone(phone) {
    const cleaned = phone.replace(/\D/g, '');
    return cleaned.length === 10;
}

function validateLoanData(loanType, data) {
    const config = LOAN_TYPE_CONFIG[loanType];

    if (!config) {
        throw new Error(`Invalid loan type: ${loanType}`);
    }

    // Check required fields
    for (const field of config.requiredFields) {
        const value = data[field];

        // Check if field is missing or null/undefined
        if (value === null || value === undefined) {
            throw new Error(`Missing required field: ${field}`);
        }

        // For string fields, check if empty after trimming
        if (typeof value === 'string' && value.trim() === '') {
            throw new Error(`Missing required field: ${field}`);
        }

        // For number fields, check if valid
        if (typeof value === 'number' && isNaN(value)) {
            throw new Error(`Invalid value for ${field}`);
        }
    }

    // Validate email
    if (!validateEmail(data.email)) {
        throw new Error('Invalid email address');
    }

    // Validate contact number
    if (!validatePhone(data.contactNumber)) {
        throw new Error('Contact number must be 10 digits');
    }

    // Validate alternate number if provided
    if (data.alternateNumber && !validatePhone(data.alternateNumber)) {
        throw new Error('Alternate number must be 10 digits');
    }

    // Special validation for Education Loan (BL/PL mode)
    if (loanType === 'education_loan' && data.loanMode) {
        const mode = data.loanMode;
        const conditionalFields = mode === 'pl'
            ? config.conditionalFields.pl_mode
            : config.conditionalFields.bl_mode;

        for (const field of conditionalFields) {
            if (!data[field]) {
                throw new Error(`Missing required field for ${mode} mode: ${field}`);
            }
        }
    }

    return true;
}

// ============================================================
// GENERATE APPLICATION ID
// ============================================================

async function generateApplicationId(loanType, connection) {
    const config = LOAN_TYPE_CONFIG[loanType];
    const prefix = config.prefix;

    // Get count of applications for this loan type
    const [rows] = await connection.query(
        'SELECT COUNT(*) as count FROM loan_applications WHERE loan_type = ?',
        [loanType]
    );

    const count = rows[0].count + 1;
    const year = new Date().getFullYear();

    // Format: PL-2025-0001
    return `${prefix}-${year}-${String(count).padStart(4, '0')}`;
}

// ============================================================
// EXTRACT COMMON FIELDS
// ============================================================

function extractCommonFields(data) {
    return {
        fullName: data.fullName?.trim() || null,
        email: data.email?.toLowerCase().trim() || null,
        contactNumber: data.contactNumber?.replace(/\D/g, '') || null,
        companyName: data.companyName?.trim() || null,
        loanAmount: data.loanAmount ? parseFloat(String(data.loanAmount).replace(/[^0-9.]/g, '')) : null,
        location: data.location?.trim() || null
    };
}

// ============================================================
// HEALTH CHECK ENDPOINT
// ============================================================

app.get('/api/health', (req, res) => {
    res.json({
        success: true,
        message: 'Server is running',
        timestamp: new Date().toISOString()
    });
});

// ============================================================
// ROOT ROUTE - Redirect to form or show available forms
// ============================================================

app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'sri-solutions-lovable.html'));
    // res.send(`
    //     <!DOCTYPE html>
    //     <html>
    //     <head>
    //         <title>Sri Solutions - Loan Applications</title>
    //         <style>
    //             body { 
    //                 font-family: Arial, sans-serif; 
    //                 max-width: 800px; 

    //                 margin: 50px auto; 
    //                 padding: 20px;
    //             }
    //             h1 { color: #1D5184; }
    //             .form-link { 
    //                 display: block; 
    //                 padding: 15px; 
    //                 margin: 10px 0; 
    //                 background: #f0f9ff; 
    //                 border-left: 4px solid #1D5184;
    //                 text-decoration: none;
    //                 color: #333;
    //                 border-radius: 4px;
    //             }
    //             .form-link:hover { background: #e0f2fe; }
    //         </style>
    //     </head>
    //     <body>
    //         <h1>🏦 Sri Solutions - Loan Application Forms</h1>
    //         <p>Select a loan type to apply:</p>
    //         <a href="/balance-transfer-api.html" class="form-link">
    //             <strong>Balance Transfer / Top-Up Application</strong><br>
    //             <small>Transfer your existing loan or get additional funds</small>
    //         </a>
    //         <hr style="margin: 30px 0;">
    //         <p><small>Server Status: <strong style="color: green;">✓ Running</strong> | API: <a href="/api/health">/api/health</a></small></p>
    //     </body>
    //     </html>
    // `);
});

// ============================================================
// MAIN SUBMISSION ENDPOINT
// ============================================================

app.post('/api/loan-application', async (req, res) => {

    let connection;

    try {
        const data = req.body;

        console.log('Received application data:', { loanType: data.loanType, email: data.email });

        // Validate loan type
        if (!data.loanType || !LOAN_TYPE_CONFIG[data.loanType]) {
            return res.status(400).json({
                success: false,
                message: 'Invalid or missing loan type'
            });
        }

        const loanType = data.loanType;

        // Validate data
        try {
            validateLoanData(loanType, data);
        } catch (validationError) {
            return res.status(400).json({
                success: false,
                message: validationError.message
            });
        }

        // Extract common fields
        const commonFields = extractCommonFields(data);

        // Get client metadata
        const ipAddress = req.ip || req.connection.remoteAddress || 'unknown';
        const userAgent = req.get('user-agent') || null;



        // Get database connection
        connection = await pool.getConnection();
        await connection.beginTransaction();

        try {
            // Generate application ID
            const applicationId = await generateApplicationId(loanType, connection);

            // Insert into database
            const [result] = await connection.query(
                `INSERT INTO loan_applications (
                    application_id,
                    loan_type,
                    full_name,
                    email,
                    contact_number,
                    company_name,
                    loan_amount,
                    location,
                    form_data,
                    status,
                    ip_address,
                    user_agent
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
                [
                    applicationId,
                    loanType,
                    commonFields.fullName,
                    commonFields.email,
                    commonFields.contactNumber,
                    commonFields.companyName,
                    commonFields.loanAmount,
                    commonFields.location,
                    JSON.stringify(data),
                    'pending',
                    ipAddress,
                    userAgent
                ]
            );

            // Audit log temporarily disabled for quick setup
            // await connection.query(
            //     `INSERT INTO application_audit_log (
            //         application_id,
            //         action,
            //         new_value,
            //         changed_by
            //     ) VALUES (?, ?, ?, ?)`,
            //     [result.insertId, 'application_submitted', 'pending', 'system']
            // );

            await connection.commit();

            console.log('Application submitted successfully:', applicationId);

            res.status(201).json({
                success: true,
                message: 'Application submitted successfully',
                data: {
                    applicationId,
                    loanType,
                    submittedAt: data.submittedAt
                }
            });

        } catch (error) {
            await connection.rollback();
            throw error;
        }

    } catch (error) {
        console.error('Error submitting application:', error);
        res.status(500).json({
            success: false,
            message: 'Failed to submit application. Please try again.',
            error: process.env.NODE_ENV === 'development' ? error.message : undefined
        });
    } finally {
        if (connection) {
            connection.release();
        }
    }
});

// ============================================================
// GET SINGLE APPLICATION
// ============================================================

app.get('/api/loan-application/:id', async (req, res) => {
    try {
        const applicationId = req.params.id;

        const [rows] = await pool.query(
            'SELECT * FROM loan_applications WHERE application_id = ?',
            [applicationId]
        );

        if (rows.length === 0) {
            return res.status(404).json({
                success: false,
                message: 'Application not found'
            });
        }

        res.json({
            success: true,
            application: rows[0]
        });

    } catch (error) {
        console.error('Error fetching application:', error);
        res.status(500).json({
            success: false,
            message: 'Server error occurred'
        });
    }
});

// ============================================================
// LIST ALL APPLICATIONS (WITH FILTERS)
// ============================================================

app.get('/api/loan-applications', async (req, res) => {
    try {
        const {
            loanType,
            status,
            page = 1,
            limit = 20,
            searchTerm
        } = req.query;

        const offset = (page - 1) * limit;

        let query = 'SELECT * FROM loan_applications WHERE 1=1';
        const params = [];

        if (loanType && LOAN_TYPE_CONFIG[loanType]) {
            query += ' AND loan_type = ?';
            params.push(loanType);
        }

        if (status) {
            query += ' AND status = ?';
            params.push(status);
        }

        if (searchTerm) {
            query += ' AND (full_name LIKE ? OR email LIKE ? OR application_id LIKE ?)';
            const searchPattern = `%${searchTerm}%`;
            params.push(searchPattern, searchPattern, searchPattern);
        }

        query += ' ORDER BY submitted_at DESC LIMIT ? OFFSET ?';
        params.push(parseInt(limit), parseInt(offset));

        const [rows] = await pool.query(query, params);

        // Get total count
        let countQuery = 'SELECT COUNT(*) as total FROM loan_applications WHERE 1=1';
        const countParams = [];

        if (loanType && LOAN_TYPE_CONFIG[loanType]) {
            countQuery += ' AND loan_type = ?';
            countParams.push(loanType);
        }

        if (status) {
            countQuery += ' AND status = ?';
            countParams.push(status);
        }

        if (searchTerm) {
            countQuery += ' AND (full_name LIKE ? OR email LIKE ? OR application_id LIKE ?)';
            const searchPattern = `%${searchTerm}%`;
            countParams.push(searchPattern, searchPattern, searchPattern);
        }

        const [countRows] = await pool.query(countQuery, countParams);
        const total = countRows[0].total;

        res.json({
            success: true,
            applications: rows,
            pagination: {
                page: parseInt(page),
                limit: parseInt(limit),
                total,
                totalPages: Math.ceil(total / limit)
            }
        });

    } catch (error) {
        console.error('Error listing applications:', error);
        res.status(500).json({
            success: false,
            message: 'Server error occurred'
        });
    }
});

// ============================================================
// UPDATE APPLICATION STATUS
// ============================================================

app.patch('/api/loan-application/:id/status', async (req, res) => {
    let connection;

    try {
        const applicationId = req.params.id;
        const { status, comment } = req.body;

        const validStatuses = ['pending', 'under_review', 'approved', 'rejected', 'contacted', 'documents_pending'];

        if (!validStatuses.includes(status)) {
            return res.status(400).json({
                success: false,
                message: 'Invalid status value'
            });
        }

        connection = await pool.getConnection();
        await connection.beginTransaction();

        try {
            // Update status
            const [result] = await connection.query(
                'UPDATE loan_applications SET status = ? WHERE application_id = ?',
                [status, applicationId]
            );

            if (result.affectedRows === 0) {
                await connection.rollback();
                return res.status(404).json({
                    success: false,
                    message: 'Application not found'
                });
            }

            // Get application ID for audit log
            const [appRows] = await connection.query(
                'SELECT id FROM loan_applications WHERE application_id = ?',
                [applicationId]
            );
            const appId = appRows[0].id;

            // Audit log and comments temporarily disabled for quick setup
            // await connection.query(
            //     'INSERT INTO application_audit_log (application_id, action, new_value, changed_by) VALUES (?, ?, ?, ?)',
            //     [appId, 'status_changed', status, 'system']
            // );

            // if (comment) {
            //     await connection.query(
            //         'INSERT INTO application_comments (application_id, comment, comment_type, created_by) VALUES (?, ?, ?, ?)',
            //         [appId, comment, 'internal', 'system']
            //     );
            // }

            await connection.commit();

            res.json({
                success: true,
                message: 'Status updated successfully'
            });

        } catch (error) {
            await connection.rollback();
            throw error;
        }

    } catch (error) {
        console.error('Error updating status:', error);
        res.status(500).json({
            success: false,
            message: 'Server error occurred'
        });
    } finally {
        if (connection) {
            connection.release();
        }
    }
});

// ============================================================
// STATISTICS ENDPOINT
// ============================================================

app.get('/api/statistics', async (req, res) => {
    try {
        // Total applications
        const [totalRows] = await pool.query('SELECT COUNT(*) as total FROM loan_applications');

        // By loan type
        const [typeRows] = await pool.query(`
            SELECT 
                loan_type,
                COUNT(*) as count,
                SUM(loan_amount) as total_amount
            FROM loan_applications
            GROUP BY loan_type
        `);

        // By status
        const [statusRows] = await pool.query(`
            SELECT 
                status,
                COUNT(*) as count
            FROM loan_applications
            GROUP BY status
        `);

        // Recent applications (last 7 days)
        const [recentRows] = await pool.query(`
            SELECT COUNT(*) as count
            FROM loan_applications
            WHERE submitted_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)
        `);

        res.json({
            success: true,
            statistics: {
                total: totalRows[0].total,
                recent_7_days: recentRows[0].count,
                by_loan_type: typeRows,
                by_status: statusRows
            }
        });

    } catch (error) {
        console.error('Error fetching statistics:', error);
        res.status(500).json({
            success: false,
            message: 'Server error occurred'
        });
    }
});

// ============================================================
// 404 HANDLER
// ============================================================

app.use((req, res) => {
    res.status(404).json({
        success: false,
        message: 'Endpoint not found'
    });
});

// ============================================================
// GLOBAL ERROR HANDLER
// ============================================================

app.use((err, req, res, next) => {
    console.error('Unhandled error:', err);
    res.status(500).json({
        success: false,
        message: 'Internal server error',
        error: process.env.NODE_ENV === 'development' ? err.message : undefined
    });
});

// ============================================================
// START SERVER
// ============================================================

const PORT = 3001;

async function startServer() {
    try {
        // Initialize database connection
        const dbConnected = await initializeDatabase();

        if (!dbConnected) {
            console.warn('⚠ Warning: Database not connected. Server will start but API calls may fail.');
        }

        // Start the server
        app.listen(PORT, '0.0.0.0', () => {
            console.log(`
╔═══════════════════════════════════════════════════════╗
║  Sri Solutions - Loan Application API Server         ║
║  Server running on port ${PORT}                       ║
║                                                        ║
║  Endpoints:                                           ║
║  • GET    /api/health                                ║
║  • POST   /api/loan-application                       ║
║  • GET    /api/loan-application/:id                    ║
║  • GET    /api/loan-applications                      ║
║  • PATCH  /api/loan-application/:id/status           ║
║  • GET    /api/statistics                             ║
║                                                        ║
║  Supported Loan Types: 12                             ║
║  • personal_loan        • business_loan              ║
║  • home_loan            • auto_loan                   ║
║  • working_capital      • od_cc                        ║
║  • lap_loan             • education_loan              ║
║  • commercial_vehicle   • commercial_equipment       ║
║  • balance_transfer     • cgtsme_loan                 ║
╚═══════════════════════════════════════════════════════╝
            `);
        });

    } catch (error) {
        console.error('Failed to start server:', error);
        process.exit(1);
    }
}

// ============================================================
// ERROR HANDLING
// ============================================================

process.on('unhandledRejection', (error) => {
    console.error('Unhandled Rejection:', error);
});

process.on('uncaughtException', (error) => {
    console.error('Uncaught Exception:', error);
    process.exit(1);
});

process.on('SIGTERM', async () => {
    console.log('SIGTERM received. Closing server...');
    if (pool) {
        await pool.end();
    }
    process.exit(0);
});

process.on('SIGINT', async () => {
    console.log('SIGINT received. Closing server...');
    if (pool) {
        await pool.end();
    }
    process.exit(0);
});

// Start the server
startServer();
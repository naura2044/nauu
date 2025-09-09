import connection from "../db.js U";

export async function ngambilDataUsers() {
    const [users] = await connection.query(
        'SELECT * FROM users'
    )

    return users 
}    
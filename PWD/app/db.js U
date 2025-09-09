import Link from 'next/link'
import { ngambildatausers } from '../lib/action'

export async function Profile() {
const users = await ngambildatausers()


    return( 
            <table>
            <thead>
                <tr>
                    <td className=""></td>
                    <td className=""></td>
                    
                </tr>
            </thead>
            <tbody>
                {
                    users.map((row) =>
                <tr>
                    <td className="border">{row.id}</td>
                    <td className="border">{row.name}</td>
                </tr>
                )
                }
            </tbody>
            </table>
    );
}
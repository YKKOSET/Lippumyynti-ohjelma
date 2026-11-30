import { useState } from 'react';

import { Box, Paper, Typography, TextField, Button, Alert } from '@mui/material';

import { kirjaudu } from '../components/LippuTietokanta';

function Login({ onLoginSuccess }) {

    const [username, setUsername] = useState('');
    const [password, setPassword] = useState('');
    const [virhe, setVirhe] = useState('');
    const [lataa, setLataa] = useState(false);

    const handleSubmit = async (e) => {
        e.preventDefault();

        setVirhe('');
        setLataa(true);

        try {
            await kirjaudu(username, password);
            onLoginSuccess();

        } catch (err) {
            setVirhe('Virheellinen käyttäjätunnus tai salasana');

        } finally {
            setLataa(false);
        }
    };

    return (
        <Box sx={{ minHeight: '100vh', display: 'flex', alignItems: 'center', justifyContent: 'center', bgcolor: 'background.default', p: 2 }}>
            <Paper elevation={5} sx={{ width: '100%', maxWidth: 400, p: 4, borderRadius: 3 }} >
                <Typography variant="h4" sx={{ textAlign: 'center', fontWeight: 'bold' }} gutterBottom >TicketGuru</Typography>

                <Typography color="text.secondary" sx={{ textAlign: 'center', mb: 3 }} > Kirjaudu sisään </Typography>

                {virhe && (
                    <Alert severity="error" sx={{ mb: 2 }}>
                        {virhe}
                    </Alert>
                )}

                <Box component="form" onSubmit={handleSubmit}>

                    <TextField label="Käyttäjätunnus" value={username} onChange={(e) => setUsername(e.target.value)} fullWidth required margin="normal" autoComplete="username" autoFocus />

                    <TextField label="Salasana" type="password" value={password} onChange={(e) => setPassword(e.target.value)} fullWidth required margin="normal" autoComplete="current-password" />

                    <Button type="submit" variant="contained" fullWidth disabled={lataa} sx={{ mt: 3, py: 1.5 }} >
                        {lataa ? 'Kirjaudutaan...' : 'Kirjaudu'}
                    </Button>

                </Box>
            </Paper>
        </Box>
    );
}

export default Login;
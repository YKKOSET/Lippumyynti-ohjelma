import { Box, Paper, Typography, Button } from '@mui/material';
import BlockIcon from '@mui/icons-material/Block';
import { useNavigate } from 'react-router';

function EiOikeuksia() {

    const navigate = useNavigate();

    return (
        <Box sx={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: '60vh', p: 2 }} >
            <Paper elevation={3} sx={{ maxWidth: 450, width: '100%', p: 4, textAlign: 'center', borderRadius: 3 }}>
                <BlockIcon color="error" sx={{ fontSize: 65, mb: 2 }}/>

                <Typography variant="h5" fontWeight="bold" gutterBottom>
                    Ei käyttöoikeuksia
                </Typography>

                <Typography color="text.secondary" sx={{ mb: 3 }}>
                    Sinulla ei ole oikeuksia tämän sivun tai toiminnon
                    käyttämiseen. Ota tarvittaessa yhteyttä ylläpitäjään.
                </Typography>

                <Button variant="contained" onClick={() => navigate('/')}>
                    Takaisin etusivulle
                </Button>
            </Paper>
        </Box>
    );
}

export default EiOikeuksia;
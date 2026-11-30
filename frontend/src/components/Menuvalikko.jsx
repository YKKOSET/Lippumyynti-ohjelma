import { useState, useEffect } from 'react';
import { Link, Outlet, useLocation } from 'react-router';

import Box from '@mui/material/Box';
import MenuItem from '@mui/material/MenuItem';
import ListItemText from '@mui/material/ListItemText';
import IconButton from '@mui/material/IconButton';
import Typography from '@mui/material/Typography';
import Menu from '@mui/material/Menu';
import MenuIcon from '@mui/icons-material/Menu';
import HomeIcon from '@mui/icons-material/Home';
import ListItemIcon from '@mui/material/ListItemIcon';
import PointOfSaleIcon from '@mui/icons-material/PointOfSale';
import ReceiptLongIcon from '@mui/icons-material/ReceiptLong';
import CheckIcon from '@mui/icons-material/Check';
import EditCalendarIcon from '@mui/icons-material/EditCalendar';
import LockIcon from '@mui/icons-material/Lock';
import { Alert } from '@mui/material';
import EiOikeuksia from './EiOikeuksia';

import '@fontsource/redaction';
import { api } from './LippuTietokanta';
import { kirjauduUlos } from './LippuTietokanta';
import { useNavigate } from 'react-router';

// Sivut, joille tapahtumat ja liput haetaan
const TIETOJA_TARVITSEVAT_SIVUT = ['/myynti', '/ostohistoria'];

// Palauttaa aina taulukon
const taulukoksi = (data) => (Array.isArray(data) ? data : []);

function Menuvalikko({ eiOikeuksia, setEiOikeuksia }) {
  const location = useLocation();
  const [anchorEl, setAnchorEl] = useState(null);

  // Nollataan käyttöoikeusvirhe sivua vaihdettaessa
  useEffect(() => {
    setEiOikeuksia(false);
  }, [location.pathname]);

  // Lipunmyynnin tiedot
  const [tapahtumat, setTapahtumat] = useState([]);
  const [liput, setLiput] = useState([]);
  const [lataa, setLataa] = useState(false);
  const [virhe, setVirhe] = useState('');

  // Navigoinnin mukana tullut tapahtuma
  const navigoituTapahtuma = location.state?.tapahtuma ?? null;

  // Uloskirjautumiseen
  const navigate = useNavigate();
  const logout = async () => {
    try {
      await kirjauduUlos();
      window.location.href = '/';
    } catch (err) {
      console.error('Uloskirjautuminen epäonnistui:', err);
    }
  };

  // Haetaan tapahtumat ja liput, kun "Myynti" tai "Osto historia" -näkymä avataan
  useEffect(() => {

    // Tyhjennetään edellisen sivun virhe navigoinnin yhteydessä
    setVirhe('');
    if (!TIETOJA_TARVITSEVAT_SIVUT.includes(location.pathname)) {
      return;
    }

    const ac = new AbortController();

    const haeKaikki = async () => {
      setLataa(true);
      setVirhe('');
      try {
        const [t, l] = await Promise.all([
          api.tapahtumat.hae(ac.signal),
          api.liput.hae(ac.signal),
        ]);
        setTapahtumat(taulukoksi(t));
        setLiput(taulukoksi(l));
      } catch (err) {
        if (err.name === 'AbortError') return;
        console.error('Tietojen haku epäonnistui:', err);
        setVirhe('Tietojen haku epäonnistui');
      } finally {
        if (!ac.signal.aborted) setLataa(false);
      }
    };

    haeKaikki();
    return () => ac.abort();
  }, [location.pathname]);

  //menu auki:
  const menuOpen = (e) => {
    setAnchorEl(e.currentTarget);
  }

  //menu kiinni:
  const menuClose = () => {
    setAnchorEl(null);
  }


  const menu =
    <Menu anchorEl={anchorEl} open={Boolean(anchorEl)} onClose={menuClose}>

      <MenuItem onClick={menuClose} component={Link} to='/'>
        <ListItemIcon><HomeIcon /></ListItemIcon>
        <ListItemText primary='Etusivu' />
      </MenuItem>

      <MenuItem onClick={menuClose} component={Link} to='/tarkistus'>
        <ListItemIcon><CheckIcon /></ListItemIcon>
        <ListItemText primary='Tarkistus' />
      </MenuItem>

      <MenuItem onClick={menuClose} component={Link} to='/myynti'>
        <ListItemIcon><PointOfSaleIcon /></ListItemIcon>
        <ListItemText primary='Myynti' />
      </MenuItem>

      <MenuItem onClick={menuClose} component={Link} to='/ostohistoria'>
        <ListItemIcon><ReceiptLongIcon /></ListItemIcon>
        <ListItemText primary='Myyntiraportti' />
      </MenuItem>

      <MenuItem onClick={menuClose} component={Link} to='/lisaatapahtuma'>
        <ListItemIcon><EditCalendarIcon /></ListItemIcon>
        <ListItemText primary='Lisää tapahtuma' />
      </MenuItem>

    </Menu>;


  return (
    <>
      <Box sx={{ top: 0, left: 0, display: 'flex', alignItems: 'center', p: 1, bgcolor: 'secondary.main', color: 'secondary.contrastText' }}>
        <IconButton onClick={menuOpen} sx={{ color: 'inherit' }}>
          <MenuIcon />
        </IconButton>

        {menu}

        <Typography sx={{ fontFamily: '"Redaction", serif' }}>TicketGuru</Typography>


        <Box sx={{ flexGrow: 1 }} />
        <IconButton onClick={logout} sx={{ color: 'inherit' }} title="Kirjaudu ulos"><LockIcon />
        </IconButton>


      </Box>

    <Box>
      {eiOikeuksia ? (
        <EiOikeuksia />
      ) : (
        <>
          {virhe && (
            <Alert severity="error">
              {virhe}
            </Alert>
          )}
        <Outlet context={{ tapahtumat, liput, lataa, virhe, navigoituTapahtuma }} />

        </>
      )}
    </Box>
  </>
);
}

export default Menuvalikko;
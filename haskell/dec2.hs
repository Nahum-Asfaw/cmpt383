-- head "cat" -> 'c'
-- head $ "cat" -> 'c'
-- ($) head "cat" -> 'c'
-- $ :: (a->b) -> a -> b
-- head $ tail "cat" -> 'a', $ has a lower priority, so (tail "cat") is done first
-- then we have head "at". Means you don't need to use brackets

heads :: [[a]] -> [a]
heads = map head

-- map :: (a->b) -> [a] -> [b]
-- Functor: fmap 
--Class Functor f where
--    fmap :: (a->b) -> f a -> f b

-- data Maybe a = Nothing | Just a
-- fmapM :: (a->b) -> Maybe a -> Maybe b
-- fmap f Nothing  = Nothing
-- fmap f (Just x) = Just (f x)
-- functions -> Functor fmap | -> Applicaive functor (generalization) | -> Monad

-- Functor Laws
-- type signature alone doesn't guarantee a functor
-- fmap :: Functor f => (f->b) -> f a -> f b
-- Functor Law 1) fmap id = id
-- Functor Law 2) fmap (g . h) = (fmap g) . (fmap h)
-- demo for 1)
-- map id [x, y, z]
-- = [id x, id y, id z]
-- = [x, y, z]
-- = id [x, y, z]
-- = QED

--  Maybe Demo:
--       f 
-- fmapM id (Just 3)
-- = Just (id 3)
-- id (Just 3)
-- QED
-- Nothing Case:
-- fmap id Nothing
-- = Nothing
-- = id Nothing
-- QED

-- Potential Final Q: map [x, y, z] to the maybe type

-- demo for 2)
-- map (g . h) [x, y, z]
-- = [(g.h) x, (g.h) y, (g.h) z]
-- = [g(h x), g(h y), g(h z)]
-- = map g [(h x), (h y), (h z)]
-- = map g (map h [x, y, z])
-- = (map g) . (map h) [x, y, z]
-- = QED

-- Potential Final Q: Do the same proof for Maybe

toM :: a -> (Maybe a)
toM a = Just a

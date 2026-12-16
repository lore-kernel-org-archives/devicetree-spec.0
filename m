Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438305;
	b=x7TaVPO600xxD3UIMTngzwBkAxHpeK5d7pyxsbPhqn4PW1yDbY8+vRIHHLw0m5RVcLpz
	 x8QXHl43gzGIur1rBGfbtUngSk6vfeZ9oESsTpKDC/qOFjx3mSzapOikn9DgyCAqW9CSJ
	 MytdDV+96+FiUme+94f4AVZZDpHzYf7zUxXfRcjEE4o3zIlb6LRRVbzyFM+QB/J3sisaz
	 NWb971jh1m1tT/zLkH/M6Fk2cwPwKNf2Ve5R9BxxWh4BGNiINkb6w3BkGs7CHrSLQTLGo
	 I0TngOaYEqjh4U/Zi1gxF1m3HxIizbTVt2CtyQguB0tO8LG3aHIoOaMJAdiidRd3ixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438305;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=A++w6MtGNZA748hnO+nTWWCznDZ/lTmbvnwqfaL8vNc=;
	b=cxul4rWvl5+Zeqkd8Eu0DBqzCKYJacdfFQVYeevX0kYqum068xy+E7ZrppPrwZh7v8PF
	 ng/MTN/ovbl1Cmw1t7XBSzqy6aS44j5fdaogRcnmk/8v2lTWqGFXVi3ppknceh1MwcXpc
	 CBRus1CwcLzeoAjYa/UNBWmnzJUk5tUjpzsZmVZ9Gnac18QG8QRRaAmColJw50KXT/ye5
	 2JdwEiKbjaMQZSwdZ+7umKJR+6WG/+UTJvr7aPacihvcYrPBRNATAKCkuO2TcCzGpl/b1
	 +uXO8l8Ef51Rkw6HEC7l+b333GnpaYSD5PjFundkgEDwlTPaYF+PpOvKF7j3NO1NQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qfAbEbPi;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05A7606A31D;
	Wed, 16 Dec 2026 16:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qfAbEbPi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 019801A1AE1;
	Wed, 16 Dec 2026 16:25:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF13660887;
	Wed, 16 Dec 2026 16:25:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 37F4A103C1F71;
	Wed, 16 Dec 2026 17:24:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797438301; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=A++w6MtGNZA748hnO+nTWWCznDZ/lTmbvnwqfaL8vNc=;
	b=qfAbEbPiOxQAOiVbwH2cR+O9a0rQoBm8PDibY4oVdlabratMoCuNe9uWYGfAmI072S4D+J
	NzyF/WKTR0ZyWR+pJq3/7XHCp33CkrqWHSLDPvwT4hjP4siFlZlWN6NSzFijm1c26AtPYE
	kHQQat76sozoINjXeiXRUGLtgjQleOxqzgGfr21EU7uSZ6+QWPRKEUcLHpxn5f/OkKiC3p
	tDG9KcfhafokZfSqaywmZtFVMqz7FB2WQ4gPXuDX2Dl25ECWKdi+TJmeXrWDbON7IdyuHY
	Y+gYlgH+FPGiq0BqINqlwivRIYEvPyytyqsnY2LWAZ7crHRMMe8R7SNsCLNjlA==
Date: Wed, 16 Dec 2026 17:24:56 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: David Gibson <david@gibson.dropbear.id.au>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>, Frank Li <Frank.Li@nxp.com>, David
 Lechner <dlechner@baylibre.com>, Ayush Singh <ayush@beagleboard.org>, Geert
 Uytterhoeven <geert@linux-m68k.org>, devicetree-compiler@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree-spec@vger.kernel.org, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray
 <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v4 02/22] tests: Add a test for fdt_root_offset()
Message-ID: <20261216172456.4d0812a8@bootlin.com>
In-Reply-To: <ayDWirKCgxXvlJNW@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
	<20261126112239.636284-3-herve.codina@bootlin.com>
	<ayDWirKCgxXvlJNW@gractus.seuss>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: devicetree-spec@vger.kernel.org
List-Id: <devicetree-spec.vger.kernel.org>
List-Post: <mailto:devicetree-spec@vger.kernel.org>
List-Help: <mailto:devicetree-spec+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-spec+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-spec+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-spec+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi David,

On Tue, 15 Dec 2026 16:56:39 +1100
David Gibson <david@gibson.dropbear.id.au> wrote:

> On Thu, Nov 26, 2026 at 12:22:19PM +0100, Herve Codina wrote:
> > The fdt_root_offset() function has been recently introduced.
> > 
> > Add a specific test for this function.  
> 
> One nit noted below.  This can be folded into the first patch.

Ok, will be folded in the next iteration.

> 
> > 
> > Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> > ---
> >  tests/.gitignore     |  1 +
> >  tests/Makefile.tests |  4 ++--
> >  tests/meson.build    |  2 ++
> >  tests/root_offset.c  | 45 +++++++++++++++++++++++++++++++++++++++++
> >  tests/run_tests.sh   |  3 +++
> >  tests/treegen.c      | 48 ++++++++++++++++++++++++++++++++++++++++++++
> >  6 files changed, 101 insertions(+), 2 deletions(-)
> >  create mode 100644 tests/root_offset.c
> > 

...

> > +/* Tree with the root node at the offset 12 */
> > +static struct buf make_root_offset_12(void)
> > +{
> > +	struct buf b = buf_init();
> > +	size_t hdr;
> > +	size_t p_int, p_sn_int;
> > +
> > +	hdr = emit_fdt_header(&b);
> > +	emit_align(&b, 8);
> > +
> > +	emit_rsvmap_empty(&b, hdr);
> > +	emit_rsvmap_empty(&b, hdr);  
> 
> Why two calls to emit_rsvmap_empty()?

Oops, my mistake.

Will be fixed in the next iteration.

Best regards,
Hervé

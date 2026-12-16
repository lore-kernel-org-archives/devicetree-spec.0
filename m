Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437624;
	b=wOD5IebVmTw2mykoqzrXdsrhBK0Bk8ax0TAHoD0U3ZvSNTiezFVpjS6Fg7dIGaO75jgO
	 E0VT+2kog81lKORVU3KGbhwyYVzo1NsOCufoOJpoBr7HzZqp5hGBUc/mIPVmko3CIknN9
	 80NvfssgL4l+TZ3iH7nl37H4Bkt970n0aBJsteUcKHeba7THNyxqThmzdo/O0nnckZkb+
	 N7+iyQ/KNdq6HuIGFvuIeoYk0WR8tGuxKdt2PhS0pX8I6lzh3TPVc5bsk6WFYqPlzOJY5
	 5lPeylE6VkjaBLMKzn3MNLzy/TFwzH/Rs5drBzcK1qrGLa3vbpWnV7Y08blwhr386CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437624;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3Q8HK9hIIS20HbXP38CNpptcLaNUNIQ7VEc9vSMv3+c=;
	b=cniGBeBxaBLjdUzhoXL66nXvLg+OPzv7GX+WI4WHpCO/Tkq0yaftKQKOEPxFN5UKfAbN
	 Z+ejl38VECpEATYjV31xA8vfzGgyqcj4yiEyEqXCPzWbKNkCV5wLfA2mwl9kvjF26eCxk
	 Iylc40AZpd/voEOMpZhxGV2Vw+E77o7SQFKaGoAwh9my/0NcZOuLEpZ56Cjw+xXSNNqz0
	 XSS5oFi8rd7AhKvoZkWfcwJRvn4xQtI6wFGS5r4Ckx9RAlEUZ5USSW/qesT5E+Xfd/aeH
	 CJzTVsPMHs3HkbDVmFJiu/FhKurrgKF75Lm8u6WaEWVG+OezJVD+SiD8nJP947Tw62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mB5l4cMF;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0B3606A324
	for <devicetree-spec@vger.kernel.org>; Wed, 16 Dec 2026 16:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0B3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mB5l4cMF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5D96C1A1AE1;
	Wed, 16 Dec 2026 16:13:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 28E0360887;
	Wed, 16 Dec 2026 16:13:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 29B9E103C1F79;
	Wed, 16 Dec 2026 17:13:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797437616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3Q8HK9hIIS20HbXP38CNpptcLaNUNIQ7VEc9vSMv3+c=;
	b=mB5l4cMF7y88U2iHABdPYhbYy9q6Q2t8L/KBGBoXjdJM4z4GrslVOkZNwBtEfgP+ajaSaQ
	zGCyO3JxT/17TSubLVAQHiDBJBIkEHn10+I/DrhfSJVY7zNsU81XcGalbdFLc8Av5LLva1
	tQM9pZbP09+cljL1mL7nIwO1Pj3Wnu2accmtWEytc2ehJDmi68zrAfP41o9oVp5q4R2zkN
	EaSdYCkC+93JVItRzQC7C+d2M4F26/cKmCpvYYNIwZwIcJsl0jRIm9RzT0CQptasT0+113
	ckBjA9sS0NMHqgMkyfxuh8mh+dEboYPCkn4/D/5dsEoyQwko19kykfLKWrd3NQ==
Date: Wed, 16 Dec 2026 17:13:28 +0100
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
Subject: Re: [PATCH v4 01/22] libfdt: Don't assume the root node is
 available at offset 0
Message-ID: <20261216171328.42fb53ee@bootlin.com>
In-Reply-To: <ayDVjzC26dZ4Xl2T@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
	<20261126112239.636284-2-herve.codina@bootlin.com>
	<ayDVjzC26dZ4Xl2T@gractus.seuss>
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

On Tue, 15 Dec 2026 16:52:43 +1100
David Gibson <david@gibson.dropbear.id.au> wrote:

...
> > diff --git a/libfdt/fdt_ro.c b/libfdt/fdt_ro.c
> > index 05903e39..1a4b3aec 100644
> > --- a/libfdt/fdt_ro.c
> > +++ b/libfdt/fdt_ro.c
> > @@ -291,7 +291,7 @@ int fdt_path_offset_namelen(const void *fdt, const char *path, int namelen)
> >  		while (*p == '/') {
> >  			p++;
> >  			if (p == end)
> > -				return offset;
> > +				goto terminate;
> >  		}
> >  		q = memchr(p, '/', end - p);
> >  		if (! q)
> > @@ -304,7 +304,13 @@ int fdt_path_offset_namelen(const void *fdt, const char *path, int namelen)
> >  		p = q;
> >  	}
> >  
> > -	return offset;
> > +terminate:
> > +	/*
> > +	 * Return a single canonical offset for the root node: if the path
> > +	 * resolved to offset 0 but the blob has FDT_NOP tags before the root,
> > +	 * report the real root offset instead.
> > +	 */
> > +	return offset ? offset : fdt_root_offset(fdt);  
> 
> It would be more natural to unconditionally initialise offset to
> fdt_root_offset() at the top of the function rather than special
> casing this for path=="/".  With this draft it gets handled here for
> path=="/" but for other cases fdt_root_offset() is still called, but
> hidden within fdt_subnode_offset_namelen() -> fdt_check_node_offset_().
> Clearer to always do it up front.

Yes indeed, it will be changed in the next iteration.

...

> > @@ -592,10 +602,17 @@ int fdt_get_path(const void *fdt, int nodeoffset, char *buf, int buflen)
> >  		return -FDT_ERR_NOSPACE;
> >  
> >  	if (!can_assume(VALID_INPUT)
> > -	    && ((err = fdt_check_node_offset_(fdt, nodeoffset)) < 0))
> > +	    && ((err = fdt_check_node_offset_(fdt, &nodeoffset)) < 0))
> >  		return err;
> >  
> > -	for (offset = 0, depth = 0;
> > +	root_offset = fdt_root_offset(fdt);
> > +	if (root_offset < 0)
> > +		return root_offset;  
> 
> I don't think you need to add the temporary and separate check...
> 
> > +
> > +	if (!nodeoffset)
> > +		nodeoffset = root_offset;
> > +
> > +	for (offset = root_offset, depth = 0;  
> 
> ... if you set offset = fdt_root_offset() here, then...
> 
> >  	     (offset >= 0) && (depth >= 0) && (offset <= nodeoffset);  
> 
> ... the offset >= 0 should catch failures from fdt_root_offset() just
> like it does for fdt_next_node().

Not directly offset = fdt_root_offset() in the for (...) but offset = root_offset.

I don't want to call fdt_root_offset() several times and I need it to:
  a) start the loop
  b) Update nodeoffset if the caller has passed nodeoffset == 0. Otherwise
     the check offset <= nodeoffset in the for(...) is not correct.

With that in mind, a temporary root_offset variable makes sense and so
checking its validity as soon as possible (i.e. right after the assignment)
makes sense too.

> 
> >  	     offset = fdt_next_node(fdt, offset, &depth)) {
> >  		while (pdepth > depth) {
> > @@ -641,13 +658,21 @@ int fdt_supernode_atdepth_offset(const void *fdt, int nodeoffset,
> >  {
> >  	int offset, depth;
> >  	int supernodeoffset = -FDT_ERR_INTERNAL;
> > +	int root_offset;
> >  
> >  	FDT_RO_PROBE(fdt);
> >  
> >  	if (supernodedepth < 0)
> >  		return -FDT_ERR_NOTFOUND;
> >  
> > -	for (offset = 0, depth = 0;
> > +	root_offset = fdt_root_offset(fdt);
> > +	if (root_offset < 0)
> > +		return root_offset;
> > +
> > +	if (!nodeoffset)
> > +		nodeoffset = root_offset;
> > +
> > +	for (offset = root_offset, depth = 0;  
> 
> Same comments as for fdt_get_path()

Same reason related to why the root_offset variable is useful and
why it is checked as soon as possible.

> 
> >  	     (offset >= 0) && (offset <= nodeoffset);
> >  	     offset = fdt_next_node(fdt, offset, &depth)) {
> >  		if (depth == supernodedepth)

...

> > @@ -690,13 +718,20 @@ int fdt_parent_offset(const void *fdt, int nodeoffset)
> >  {
> >  #if FDT_PARENT_MAX_DEPTH
> >  	int supernode[FDT_PARENT_MAX_DEPTH];
> > -	int offset, depth;
> > +	int root_offset, offset, depth;
> >  #endif
> >  	int nodedepth;
> >  
> >  #if FDT_PARENT_MAX_DEPTH
> >  	FDT_RO_PROBE(fdt);
> >  
> > +	root_offset = fdt_root_offset(fdt);
> > +	if (root_offset < 0)
> > +		return root_offset;
> > +
> > +	if (!nodeoffset)
> > +		nodeoffset = root_offset;
> > +
> >  	/*
> >  	 * Walk the tree once, remembering the most recent node seen at each
> >  	 * depth. On reaching the target node, its parent is the last node
> > @@ -708,7 +743,7 @@ int fdt_parent_offset(const void *fdt, int nodeoffset)
> >  	 * happens when nodeoffset does not name a node. Fall back in that
> >  	 * case, so that the checks below reject it
> >  	 */
> > -	for (offset = 0, depth = 0;
> > +	for (offset = root_offset, depth = 0;  
> 
> Same comments as for fdt_get_path().

Same reason.

> 
> >  	     offset >= 0 && offset <= nodeoffset;
> >  	     offset = fdt_next_node(fdt, offset, &depth)) {

...

> > @@ -390,6 +390,12 @@ int fdt_add_subnode_namelen(void *fdt, int parentoffset,
> >  
> >  	FDT_RW_PROBE(fdt);
> >  
> > +	if (!parentoffset) {
> > +		parentoffset = fdt_root_offset(fdt);
> > +		if (parentoffset < 0)
> > +			return parentoffset;
> > +	}
> > +  
> 
> Won't fdt_subnode_offset_namelen() already do the equivalent of this?

We need parentoffset later in the function to insert the subnode at the
correct offset. fdt_subnode_offset_namelen() won't help to get this
offset.

> 
> >  	offset = fdt_subnode_offset_namelen(fdt, parentoffset, name, namelen);
> >  	if (offset >= 0)
> >  		return -FDT_ERR_EXISTS;
> > diff --git a/libfdt/libfdt.h b/libfdt/libfdt.h
> > index c69a18ed..7a1915a5 100644

Best regards,
Hervé
